import DkLaw.Basic

namespace DkLaw.D.B20060038405
open DkLaw

def law : Law :=
  ⟨"B20060038405", "/eli/lta/2006/384", "BEKH",
   "Bekendtgørelse om statens hæftelsesansvar for skader, som udlændinge, der opholder sig her i landet og er omfattet af udlændingelovens § 42 a, stk. 1 eller 2, jf. stk. 3, forvolder på andre eller andr", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 2", "1", 0⟩, ⟨"§ 3", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20060038405
