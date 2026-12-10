import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20140043329
import DkLaw.D.A20170098029

namespace DkLaw.C.A20140151830
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 8", "A20120010129", "2", 1⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20140043329", "5", 0⟩, ⟨"§ 3, stk. 2", "A20140043329", "3", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20170098029_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20170098029", "4", 6⟩, ⟨"§ 4, stk. 2", "A20170098029", "4 a", 0⟩, ⟨"§ 4, stk. 2", "A20170098029", "4 b", 0⟩]
def expectedExtFaults_A20170098029_0 : List ParaFault := []
theorem ext_verified_A20170098029_0 : checkExtParaRefsTo DkLaw.D.A20170098029.law extRefs_A20170098029_0 = expectedExtFaults_A20170098029_0 := by decide +kernel

end DkLaw.C.A20140151830
