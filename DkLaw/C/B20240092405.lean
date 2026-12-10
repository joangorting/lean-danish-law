import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20190121729
import DkLaw.D.A20260075930

namespace DkLaw.C.B20240092405
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 41", "A20140043329", "19", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20190121729_0 : List ExtParaRef := [⟨"§ 17, stk. 3", "A20190121729", "69", 1⟩]
def expectedExtFaults_A20190121729_0 : List ParaFault := []
theorem ext_verified_A20190121729_0 : checkExtParaRefsTo DkLaw.D.A20190121729.law extRefs_A20190121729_0 = expectedExtFaults_A20190121729_0 := by decide +kernel

def extRefs_A20260075930_0 : List ExtParaRef := [⟨"§ 1", "A20260075930", "13", 3⟩, ⟨"§ 2", "A20260075930", "10", 0⟩, ⟨"§ 6, stk. 2", "A20260075930", "21", 1⟩, ⟨"§ 25, stk. 1", "A20260075930", "38", 1⟩, ⟨"§ 27, stk. 1", "A20260075930", "5", 2⟩]
def expectedExtFaults_A20260075930_0 : List ParaFault := []
theorem ext_verified_A20260075930_0 : checkExtParaRefsTo DkLaw.D.A20260075930.law extRefs_A20260075930_0 = expectedExtFaults_A20260075930_0 := by decide +kernel

end DkLaw.C.B20240092405
