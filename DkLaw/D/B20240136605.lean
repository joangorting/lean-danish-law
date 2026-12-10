import DkLaw.Basic

namespace DkLaw.D.B20240136605
open DkLaw

def law : Law :=
  ⟨"B20240136605", "/eli/lta/2024/1366", "BEKH",
   "Bekendtgørelse om grundkursus for medlemmer af bestyrelsen i pengeinstitutter, realkreditinstitutter og forsikringsselskaber", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "8", 0⟩, ⟨"§ 4", "9", 0⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 2", "2", 0⟩, ⟨"§ 6, stk. 2", "3", 0⟩, ⟨"§ 7", "2", 0⟩, ⟨"§ 7", "3", 0⟩, ⟨"§ 8, stk. 2", "2", 0⟩, ⟨"§ 8, stk. 2", "3", 0⟩, ⟨"§ 8, stk. 3", "2", 0⟩, ⟨"§ 8, stk. 3", "3", 0⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9", "12", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240136605
