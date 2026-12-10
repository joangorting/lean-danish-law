import DkLaw.Basic

namespace DkLaw.D.B20240013705
open DkLaw

def law : Law :=
  ⟨"B20240013705", "/eli/lta/2024/137", "BEKH",
   "Bekendtgørelse om sletning af valglisten til Europa-Parlamentsvalg af personer med dansk indfødsret, der er optaget på valglisten i en af de øvrige medlemsstater i Den Europæiske Union", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 5⟩, ⟨"§ 3", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240013705
