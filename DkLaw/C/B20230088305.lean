import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20200014529
import DkLaw.D.A20240177929
import DkLaw.D.A20250129829

namespace DkLaw.C.B20230088305
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 27, stk. 1", "A20140043329", "3", 0⟩, ⟨"§ 27, stk. 1", "A20140043329", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20140043329", "16", 5⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20200014529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200014529", "36", 4⟩]
def expectedExtFaults_A20200014529_0 : List ParaFault := []
theorem ext_verified_A20200014529_0 : checkExtParaRefsTo DkLaw.D.A20200014529.law extRefs_A20200014529_0 = expectedExtFaults_A20200014529_0 := by decide +kernel

def extRefs_A20240177929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240177929", "3", 6⟩]
def expectedExtFaults_A20240177929_0 : List ParaFault := []
theorem ext_verified_A20240177929_0 : checkExtParaRefsTo DkLaw.D.A20240177929.law extRefs_A20240177929_0 = expectedExtFaults_A20240177929_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 21, stk. 2", "A20250129829", "216", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20230088305
