import DkLaw.Basic

namespace DkLaw.D.B20140089505
open DkLaw

def law : Law :=
  ⟨"B20140089505", "/eli/lta/2014/895", "BEKH",
   "Bekendtgørelse om forretningsorden for Indsamlingsnævnet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 9, stk. 1", "13", 0⟩, ⟨"§ 9, stk. 4", "3", 0⟩, ⟨"§ 9, stk. 4", "5", 0⟩, ⟨"§ 9, stk. 4", "6", 0⟩, ⟨"§ 14", "8", 1⟩, ⟨"§ 14", "8", 2⟩, ⟨"§ 14", "9", 2⟩, ⟨"§ 14", "9", 3⟩, ⟨"§ 14", "9", 4⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 19, stk. 3", "19", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140089505
