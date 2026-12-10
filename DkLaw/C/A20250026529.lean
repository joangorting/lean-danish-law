import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20160171530
import DkLaw.D.A20240114929
import DkLaw.D.A20250124329

namespace DkLaw.C.A20250026529
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 19, stk. 8", "A20140045929", "5", 1⟩, ⟨"§ 19, stk. 8", "A20140045929", "5", 2⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 26, stk. 3", "A20160171530", "3", 1⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 15, stk. 3", "A20240114929", "3", 3⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20250124329_0 : List ExtParaRef := [⟨"§ 15, stk. 2", "A20250124329", "1", 5⟩, ⟨"§ 16, stk. 2", "A20250124329", "4", 2⟩]
def expectedExtFaults_A20250124329_0 : List ParaFault := []
theorem ext_verified_A20250124329_0 : checkExtParaRefsTo DkLaw.D.A20250124329.law extRefs_A20250124329_0 = expectedExtFaults_A20250124329_0 := by decide +kernel

end DkLaw.C.A20250026529
