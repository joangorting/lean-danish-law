import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20160171530
import DkLaw.D.A20200023729
import DkLaw.D.A20240006229

namespace DkLaw.C.A20240006029
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 4 a", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 5 a, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 5 a, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 5 a, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 5 a, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20200023729_0 : List ExtParaRef := [⟨"§ 4 a", "A20200023729", "3", 0⟩]
def expectedExtFaults_A20200023729_0 : List ParaFault := []
theorem ext_verified_A20200023729_0 : checkExtParaRefsTo DkLaw.D.A20200023729.law extRefs_A20200023729_0 = expectedExtFaults_A20200023729_0 := by decide +kernel

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"§ 6, stk. 4", "A20240006229", "25", 0⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

end DkLaw.C.A20240006029
