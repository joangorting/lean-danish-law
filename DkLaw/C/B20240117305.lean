import DkLaw.Basic
import DkLaw.D.A20100153130
import DkLaw.D.A20250031929
import DkLaw.D.B20140113005

namespace DkLaw.C.B20240117305
open DkLaw

def extRefs_A20100153130_0 : List ExtParaRef := [⟨"§ 8", "A20100153130", "3", 0⟩, ⟨"§ 15", "A20100153130", "13", 0⟩]
def expectedExtFaults_A20100153130_0 : List ParaFault := []
theorem ext_verified_A20100153130_0 : checkExtParaRefsTo DkLaw.D.A20100153130.law extRefs_A20100153130_0 = expectedExtFaults_A20100153130_0 := by decide +kernel

def extRefs_A20250031929_0 : List ExtParaRef := [⟨"§ 11", "A20250031929", "31", 2⟩, ⟨"§ 12", "A20250031929", "31", 1⟩, ⟨"Indledning (hjemmel)", "A20250031929", "5", 2⟩]
def expectedExtFaults_A20250031929_0 : List ParaFault := []
theorem ext_verified_A20250031929_0 : checkExtParaRefsTo DkLaw.D.A20250031929.law extRefs_A20250031929_0 = expectedExtFaults_A20250031929_0 := by decide +kernel

def extRefs_B20140113005_0 : List ExtParaRef := [⟨"§ 10, stk. 3", "B20140113005", "8", 0⟩]
def expectedExtFaults_B20140113005_0 : List ParaFault := []
theorem ext_verified_B20140113005_0 : checkExtParaRefsTo DkLaw.D.B20140113005.law extRefs_B20140113005_0 = expectedExtFaults_B20140113005_0 := by decide +kernel

end DkLaw.C.B20240117305
