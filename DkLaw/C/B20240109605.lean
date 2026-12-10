import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20260001329
import DkLaw.D.B20230054905

namespace DkLaw.C.B20240109605
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 33, stk. 2", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_B20230054905_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "B20230054905", "41", 5⟩, ⟨"§ 14, stk. 3", "B20230054905", "41", 5⟩]
def expectedExtFaults_B20230054905_0 : List ParaFault := []
theorem ext_verified_B20230054905_0 : checkExtParaRefsTo DkLaw.D.B20230054905.law extRefs_B20230054905_0 = expectedExtFaults_B20230054905_0 := by decide +kernel

end DkLaw.C.B20240109605
