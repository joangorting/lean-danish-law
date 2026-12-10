import DkLaw.Basic

namespace DkLaw.D.B20160176205
open DkLaw

def law : Law :=
  ⟨"B20160176205", "/eli/lta/2016/1762", "BEKH",
   "Bekendtgørelse om sikringsmæssige foranstaltninger for nukleart materiale og nukleare anlæg og udarbejdelse af sikringsplaner", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 11, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 1⟩, ⟨"§ 2, stk. 1", "3", 2⟩, ⟨"§ 2, stk. 2", "3", 3⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 5", "7", 1⟩, ⟨"§ 7, stk. 5", "7", 2⟩, ⟨"§ 7, stk. 5", "7", 3⟩, ⟨"§ 7, stk. 6", "7", 1⟩, ⟨"§ 7, stk. 6", "7", 2⟩, ⟨"§ 7, stk. 6", "7", 3⟩, ⟨"§ 7, stk. 9", "7", 8⟩, ⟨"§ 8, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 2", "7", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160176205
