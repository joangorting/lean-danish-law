import DkLaw.Basic

namespace DkLaw.D.B20020098005
open DkLaw

def law : Law :=
  ⟨"B20020098005", "/eli/lta/2002/980", "BEKH",
   "Bekendtgørelse om størrelsen pr. 1. januar 2003 af bidrag til Lønmodtagernes Garantifond til dækning af fondens udgifter", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 2", "§ 10", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20020098005
