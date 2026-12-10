import DkLaw.Basic
import DkLaw.D.A20240100829
import DkLaw.D.A20260038129

namespace DkLaw.C.B20260009605
open DkLaw

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240100829", "15", 1⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 2, stk. 4", "A20260038129", "66 y", 1⟩, ⟨"§ 2, stk. 6", "A20260038129", "16", 0⟩, ⟨"Indledning (hjemmel)", "A20260038129", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20260038129", "38", 2⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

end DkLaw.C.B20260009605
