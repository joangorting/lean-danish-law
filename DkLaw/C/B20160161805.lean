import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20240020929
import DkLaw.D.A20250129429
import DkLaw.D.A20260054429

namespace DkLaw.C.B20160161805
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 30, stk. 4", "A20140045929", "5", 1⟩, ⟨"§ 30, stk. 4", "A20140045929", "5", 2⟩, ⟨"§ 31, stk. 2", "A20140045929", "5", 1⟩, ⟨"§ 31, stk. 2", "A20140045929", "5", 2⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 37, stk. 1", "A20240020929", "1", 6⟩, ⟨"§ 37, stk. 1", "A20240020929", "1", 2⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := [⟨"§ 37, stk. 1", "A20240020929 § 1, stk. 6", "stk_out_of_range"⟩, ⟨"§ 37, stk. 1", "A20240020929 § 1, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 38, stk. 2", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 26, stk. 2", "A20260054429", "8", 1⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := [⟨"§ 26, stk. 2", "A20260054429 § 8", "repealed_para"⟩]
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20160161805
