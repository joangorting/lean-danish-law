import DkLaw.Basic
import DkLaw.D.A20260038129
import DkLaw.D.A20260062429
import DkLaw.D.B20170049705

namespace DkLaw.C.B20220107505
open DkLaw

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260038129", "12", 1⟩, ⟨"Indledning (hjemmel)", "A20260038129", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20260038129", "68", 0⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

def extRefs_A20260062429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260062429", "69", 1⟩]
def expectedExtFaults_A20260062429_0 : List ParaFault := []
theorem ext_verified_A20260062429_0 : checkExtParaRefsTo DkLaw.D.A20260062429.law extRefs_A20260062429_0 = expectedExtFaults_A20260062429_0 := by decide +kernel

def extRefs_B20170049705_0 : List ExtParaRef := [⟨"§ 5", "B20170049705", "57", 0⟩, ⟨"§ 5", "B20170049705", "58", 0⟩]
def expectedExtFaults_B20170049705_0 : List ParaFault := []
theorem ext_verified_B20170049705_0 : checkExtParaRefsTo DkLaw.D.B20170049705.law extRefs_B20170049705_0 = expectedExtFaults_B20170049705_0 := by decide +kernel

end DkLaw.C.B20220107505
