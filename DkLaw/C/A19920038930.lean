import DkLaw.Basic
import DkLaw.D.A20200012129
import DkLaw.D.A20210272929
import DkLaw.D.A20250129829

namespace DkLaw.C.A19920038930
open DkLaw

def extRefs_A20200012129_0 : List ExtParaRef := [⟨"§ 6", "A20200012129", "7", 0⟩, ⟨"§ 6", "A20200012129", "8", 1⟩, ⟨"§ 6", "A20200012129", "9", 1⟩]
def expectedExtFaults_A20200012129_0 : List ParaFault := []
theorem ext_verified_A20200012129_0 : checkExtParaRefsTo DkLaw.D.A20200012129.law extRefs_A20200012129_0 = expectedExtFaults_A20200012129_0 := by decide +kernel

def extRefs_A20210272929_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20210272929", "14", 0⟩, ⟨"§ 2, stk. 3", "A20210272929", "15", 0⟩]
def expectedExtFaults_A20210272929_0 : List ParaFault := []
theorem ext_verified_A20210272929_0 : checkExtParaRefsTo DkLaw.D.A20210272929.law extRefs_A20210272929_0 = expectedExtFaults_A20210272929_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20250129829", "226", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A19920038930
