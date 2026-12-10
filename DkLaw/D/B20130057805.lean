import DkLaw.Basic

namespace DkLaw.D.B20130057805
open DkLaw

def law : Law :=
  ⟨"B20130057805", "/eli/lta/2013/578", "BEKH",
   "Bekendtgørelse om kvalitet og sikkerhed ved organdonation, udtagning og testning (humane organer)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 6, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 2", "3", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "4", 2⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7", "5", 2⟩, ⟨"§ 8, stk. 3", "4", 2⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "4", 2⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11", "5", 2⟩, ⟨"§ 12, stk. 3", "4", 2⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 19, stk. 2", "18", 1⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 22, stk. 1", "4", 0⟩, ⟨"§ 22, stk. 1", "19", 0⟩, ⟨"§ 22, stk. 1", "21", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130057805
