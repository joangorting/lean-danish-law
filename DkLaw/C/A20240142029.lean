import DkLaw.Basic
import DkLaw.D.A20160019329
import DkLaw.D.A20210185329
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260043229

namespace DkLaw.C.A20240142029
open DkLaw

def extRefs_A20160019329_0 : List ExtParaRef := [⟨"§ 37, stk. 9", "A20160019329", "38 e", 0⟩]
def expectedExtFaults_A20160019329_0 : List ParaFault := [⟨"§ 37, stk. 9", "A20160019329 § 38 e", "missing_para"⟩]
theorem ext_verified_A20160019329_0 : checkExtParaRefsTo DkLaw.D.A20160019329.law extRefs_A20160019329_0 = expectedExtFaults_A20160019329_0 := by decide +kernel

def extRefs_A20210185329_0 : List ExtParaRef := [⟨"§ 17, stk. 3", "A20210185329", "86 a", 1⟩]
def expectedExtFaults_A20210185329_0 : List ParaFault := []
theorem ext_verified_A20210185329_0 : checkExtParaRefsTo DkLaw.D.A20210185329.law extRefs_A20210185329_0 = expectedExtFaults_A20210185329_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 37, stk. 3", "A20250129429", "279", 0⟩, ⟨"§ 37, stk. 4", "A20250129429", "279", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 36, stk. 1", "A20250129829", "413", 0⟩, ⟨"§ 36, stk. 1", "A20250129829", "414", 0⟩, ⟨"§ 36, stk. 1", "A20250129829", "430", 0⟩, ⟨"§ 36, stk. 1", "A20250129829", "641", 1⟩, ⟨"§ 36, stk. 1", "A20250129829", "641", 2⟩, ⟨"§ 36, stk. 1", "A20250129829", "641", 3⟩, ⟨"§ 36, stk. 1", "A20250129829", "641", 5⟩, ⟨"§ 38, stk. 3", "A20250129829", "834", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260043229", "5", 1⟩, ⟨"§ 1, stk. 3", "A20260043229", "5", 1⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.A20240142029
