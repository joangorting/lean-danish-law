import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20240092329
import DkLaw.D.A20250024529

namespace DkLaw.C.B20240133705
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 11, stk. 3", "A20160171530", "21", 2⟩, ⟨"§ 11, stk. 3", "A20160171530", "21", 3⟩, ⟨"§ 11, stk. 3", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20240092329_0 : List ExtParaRef := [⟨"§ 2", "A20240092329", "7", 0⟩, ⟨"§ 2", "A20240092329", "10", 0⟩, ⟨"§ 2", "A20240092329", "11", 0⟩, ⟨"§ 10, stk. 2", "A20240092329", "52", 0⟩]
def expectedExtFaults_A20240092329_0 : List ParaFault := []
theorem ext_verified_A20240092329_0 : checkExtParaRefsTo DkLaw.D.A20240092329.law extRefs_A20240092329_0 = expectedExtFaults_A20240092329_0 := by decide +kernel

def extRefs_A20250024529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250024529", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20250024529", "18", 5⟩, ⟨"Indledning (hjemmel)", "A20250024529", "20", 3⟩]
def expectedExtFaults_A20250024529_0 : List ParaFault := []
theorem ext_verified_A20250024529_0 : checkExtParaRefsTo DkLaw.D.A20250024529.law extRefs_A20250024529_0 = expectedExtFaults_A20250024529_0 := by decide +kernel

end DkLaw.C.B20240133705
