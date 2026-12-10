import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20260080829
import DkLaw.D.B20260033105

namespace DkLaw.C.B20140141205
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 1", "A20260080829", "74 m", 0⟩, ⟨"§ 3, stk. 5", "A20260080829", "79", 1⟩, ⟨"Indledning (hjemmel)", "A20260080829", "46", 5⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_B20260033105_0 : List ExtParaRef := [⟨"§ 3, stk. 5", "B20260033105", "2", 2⟩]
def expectedExtFaults_B20260033105_0 : List ParaFault := []
theorem ext_verified_B20260033105_0 : checkExtParaRefsTo DkLaw.D.B20260033105.law extRefs_B20260033105_0 = expectedExtFaults_B20260033105_0 := by decide +kernel

end DkLaw.C.B20140141205
