import DkLaw.Basic

namespace DkLaw.D.B19950015605
open DkLaw

def law : Law :=
  ⟨"B19950015605", "/eli/lta/1995/156", "BEKH",
   "Bekendtgørelse om regulering af erstatnings- og godtgørelsesbeløb i henhold til lov om erstatningsansvar", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 3", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19950015605
