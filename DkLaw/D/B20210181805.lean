import DkLaw.Basic

namespace DkLaw.D.B20210181805
open DkLaw

def law : Law :=
  ⟨"B20210181805", "/eli/lta/2021/1818", "BEKH",
   "Bekendtgørelse om supplerende bestemmelser for last- og passagerskibe", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 7, []⟩ .leaf) "13" ⟨"active", 8, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 5, []⟩ .leaf) "22" ⟨"active", 4, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 10, stk. 3", "11", 2⟩, ⟨"§ 12, stk. 2", "11", 3⟩, ⟨"§ 13, stk. 8", "13", 1⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 20, stk. 1", "3", 2⟩, ⟨"§ 20, stk. 1", "7", 0⟩, ⟨"§ 20, stk. 1", "19", 0⟩, ⟨"§ 21, stk. 2", "20", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210181805
