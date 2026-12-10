import DkLaw.Basic

namespace DkLaw.D.B20240021105
open DkLaw

def law : Law :=
  ⟨"B20240021105", "/eli/lta/2024/211", "BEKH",
   "Bekendtgørelse om udbetaling af tilskud fra Arbejdsgivernes Uddannelsesbidrag til faglige udvalg og lokale uddannelsesudvalg", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 5, []⟩ (.node .leaf "7" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "4", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 3, stk. 1", "1", 2⟩, ⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 1", "3", 2⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 2⟩, ⟨"§ 4, stk. 1", "3", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240021105
