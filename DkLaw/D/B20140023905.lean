import DkLaw.Basic

namespace DkLaw.D.B20140023905
open DkLaw

def law : Law :=
  ⟨"B20140023905", "/eli/lta/2014/239", "BEKH",
   "Bekendtgørelse om generelle regler om årsrapport og revision for forvaltere af alternative investeringsfonde", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 7, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "13", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 6, stk. 4", "4", 3⟩, ⟨"§ 8, stk. 1", "5", 2⟩, ⟨"§ 8, stk. 1", "6", 1⟩, ⟨"§ 8, stk. 1", "6", 2⟩, ⟨"§ 11", "15", 0⟩, ⟨"§ 11", "8", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 2", "8", 0⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 17", "12", 0⟩, ⟨"§ 17", "13", 1⟩, ⟨"§ 17", "13", 2⟩, ⟨"§ 17", "13", 3⟩, ⟨"§ 17", "16", 0⟩, ⟨"§ 18, stk. 1", "1", 0⟩, ⟨"§ 18, stk. 1", "2", 1⟩, ⟨"§ 18, stk. 1", "3", 0⟩, ⟨"§ 18, stk. 1", "4", 0⟩, ⟨"§ 18, stk. 1", "5", 0⟩, ⟨"§ 18, stk. 1", "6", 1⟩, ⟨"§ 18, stk. 1", "7", 0⟩, ⟨"§ 18, stk. 1", "8", 0⟩, ⟨"§ 18, stk. 1", "9", 1⟩, ⟨"§ 18, stk. 1", "9", 2⟩, ⟨"§ 18, stk. 1", "9", 3⟩, ⟨"§ 18, stk. 1", "10", 0⟩, ⟨"§ 18, stk. 1", "11", 0⟩, ⟨"§ 18, stk. 1", "14", 1⟩, ⟨"§ 18, stk. 1", "15", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140023905
