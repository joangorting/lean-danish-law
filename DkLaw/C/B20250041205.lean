import DkLaw.Basic
import DkLaw.D.A20230054229
import DkLaw.D.A20240032729
import DkLaw.D.A20260011829

namespace DkLaw.C.B20250041205
open DkLaw

def extRefs_A20230054229_0 : List ExtParaRef := [⟨"§ 60, stk. 2", "A20230054229", "22", 1⟩]
def expectedExtFaults_A20230054229_0 : List ParaFault := []
theorem ext_verified_A20230054229_0 : checkExtParaRefsTo DkLaw.D.A20230054229.law extRefs_A20230054229_0 = expectedExtFaults_A20230054229_0 := by decide +kernel

def extRefs_A20240032729_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240032729", "1", 1⟩, ⟨"§ 2, stk. 1", "A20240032729", "1", 2⟩, ⟨"§ 60, stk. 2", "A20240032729", "17", 1⟩]
def expectedExtFaults_A20240032729_0 : List ParaFault := []
theorem ext_verified_A20240032729_0 : checkExtParaRefsTo DkLaw.D.A20240032729.law extRefs_A20240032729_0 = expectedExtFaults_A20240032729_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 17, stk. 2", "A20260011829", "64", 0⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20250041205
