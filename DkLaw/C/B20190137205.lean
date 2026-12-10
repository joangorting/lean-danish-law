import DkLaw.Basic
import DkLaw.D.A20260038329
import DkLaw.D.B20260009605

namespace DkLaw.C.B20190137205
open DkLaw

def extRefs_A20260038329_0 : List ExtParaRef := [⟨"§ 1", "A20260038329", "6", 2⟩, ⟨"§ 2", "A20260038329", "6", 2⟩, ⟨"§ 5", "A20260038329", "8 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260038329", "8", 5⟩, ⟨"Indledning (hjemmel)", "A20260038329", "8 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260038329", "8 a", 2⟩]
def expectedExtFaults_A20260038329_0 : List ParaFault := []
theorem ext_verified_A20260038329_0 : checkExtParaRefsTo DkLaw.D.A20260038329.law extRefs_A20260038329_0 = expectedExtFaults_A20260038329_0 := by decide +kernel

def extRefs_B20260009605_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "B20260009605", "3", 5⟩]
def expectedExtFaults_B20260009605_0 : List ParaFault := []
theorem ext_verified_B20260009605_0 : checkExtParaRefsTo DkLaw.D.B20260009605.law extRefs_B20260009605_0 = expectedExtFaults_B20260009605_0 := by decide +kernel

end DkLaw.C.B20190137205
