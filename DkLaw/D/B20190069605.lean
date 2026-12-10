import DkLaw.Basic

namespace DkLaw.D.B20190069605
open DkLaw

def law : Law :=
  ⟨"B20190069605", "/eli/lta/2019/696", "BEKH",
   "Bekendtgørelse om obligatoriske sprogprøver i grundskolen", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 4, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 5, []⟩ (.node .leaf "18" ⟨"active", 7, []⟩ .leaf))) "19" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "8", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 3", "1", 0⟩, ⟨"§ 17, stk. 4", "17", 2⟩, ⟨"§ 17, stk. 4", "17", 3⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 18, stk. 7", "18", 5⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 19, stk. 5", "19", 1⟩, ⟨"§ 19, stk. 5", "19", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190069605
