import DkLaw.Basic

namespace DkLaw.D.B20230161605
open DkLaw

def law : Law :=
  ⟨"B20230161605", "/eli/lta/2023/1616", "BEKH",
   "Bekendtgørelse om udbetaling af tilskud fra Arbejdsgivernes Uddannelsesbidrag til dækning af de faglige udvalgs udgifter til svendeprøver for elever og lærlinge, der gennemfører en uddannelse på grund", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "3", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230161605
