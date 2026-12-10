import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20190112129
import DkLaw.D.A20240057229
import DkLaw.D.A20240092329
import DkLaw.D.A20250129429
import DkLaw.D.A20260084229

namespace DkLaw.C.A20250106529
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 76, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 77, stk. 1", "A20160171530", "21", 2⟩, ⟨"§ 77, stk. 1", "A20160171530", "21", 3⟩, ⟨"§ 77, stk. 1", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20190112129_0 : List ExtParaRef := [⟨"§ 50", "A20190112129", "10", 0⟩, ⟨"§ 51", "A20190112129", "10", 0⟩]
def expectedExtFaults_A20190112129_0 : List ParaFault := []
theorem ext_verified_A20190112129_0 : checkExtParaRefsTo DkLaw.D.A20190112129.law extRefs_A20190112129_0 = expectedExtFaults_A20190112129_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 104, stk. 2", "A20240057229", "6 c", 0⟩, ⟨"§ 104, stk. 3", "A20240057229", "35", 0⟩, ⟨"§ 104, stk. 3", "A20240057229", "6 c", 2⟩, ⟨"§ 104, stk. 3", "A20240057229", "6 c", 3⟩, ⟨"§ 105, stk. 1", "A20240057229", "35", 0⟩, ⟨"§ 106, stk. 1", "A20240057229", "6 c", 0⟩, ⟨"§ 106, stk. 1", "A20240057229", "6 c", 2⟩, ⟨"§ 106, stk. 1", "A20240057229", "6 c", 3⟩, ⟨"§ 108, stk. 1", "A20240057229", "6 c", 0⟩, ⟨"§ 108, stk. 1", "A20240057229", "35", 0⟩, ⟨"§ 108, stk. 2", "A20240057229", "6 c", 0⟩, ⟨"§ 108, stk. 2", "A20240057229", "35", 0⟩, ⟨"§ 108, stk. 3", "A20240057229", "6 c", 0⟩, ⟨"§ 108, stk. 4", "A20240057229", "6 c", 0⟩, ⟨"§ 110, stk. 1", "A20240057229", "6 c", 2⟩, ⟨"§ 110, stk. 1", "A20240057229", "6 c", 3⟩, ⟨"§ 110, stk. 4", "A20240057229", "6 c", 2⟩, ⟨"§ 110, stk. 4", "A20240057229", "6 c", 3⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := [⟨"§ 104, stk. 2", "A20240057229 § 6 c", "missing_para"⟩, ⟨"§ 104, stk. 3", "A20240057229 § 6 c", "missing_para"⟩, ⟨"§ 104, stk. 3", "A20240057229 § 6 c", "missing_para"⟩, ⟨"§ 106, stk. 1", "A20240057229 § 6 c", "missing_para"⟩, ⟨"§ 106, stk. 1", "A20240057229 § 6 c", "missing_para"⟩, ⟨"§ 106, stk. 1", "A20240057229 § 6 c", "missing_para"⟩, ⟨"§ 108, stk. 1", "A20240057229 § 6 c", "missing_para"⟩, ⟨"§ 108, stk. 2", "A20240057229 § 6 c", "missing_para"⟩, ⟨"§ 108, stk. 3", "A20240057229 § 6 c", "missing_para"⟩, ⟨"§ 108, stk. 4", "A20240057229 § 6 c", "missing_para"⟩, ⟨"§ 110, stk. 1", "A20240057229 § 6 c", "missing_para"⟩, ⟨"§ 110, stk. 1", "A20240057229 § 6 c", "missing_para"⟩, ⟨"§ 110, stk. 4", "A20240057229 § 6 c", "missing_para"⟩, ⟨"§ 110, stk. 4", "A20240057229 § 6 c", "missing_para"⟩]
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20240092329_0 : List ExtParaRef := [⟨"§ 54 a", "A20240092329", "7", 0⟩, ⟨"§ 54 a", "A20240092329", "11", 0⟩, ⟨"§ 54 h, stk. 4", "A20240092329", "52", 0⟩]
def expectedExtFaults_A20240092329_0 : List ParaFault := []
theorem ext_verified_A20240092329_0 : checkExtParaRefsTo DkLaw.D.A20240092329.law extRefs_A20240092329_0 = expectedExtFaults_A20240092329_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 36", "A20250129429", "79", 0⟩, ⟨"§ 36", "A20250129429", "196", 0⟩, ⟨"§ 95, stk. 1", "A20250129429", "196", 0⟩, ⟨"§ 95, stk. 3", "A20250129429", "79", 3⟩, ⟨"§ 95, stk. 3", "A20250129429", "79", 4⟩, ⟨"§ 96, stk. 1", "A20250129429", "79", 0⟩, ⟨"§ 96, stk. 1", "A20250129429", "196", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260084229", "14", 3⟩, ⟨"§ 4, stk. 1", "A20260084229", "14", 4⟩, ⟨"§ 4, stk. 1", "A20260084229", "13", 0⟩, ⟨"§ 4, stk. 1", "A20260084229", "14", 1⟩, ⟨"§ 4, stk. 1", "A20260084229", "14", 2⟩, ⟨"§ 42, stk. 1", "A20260084229", "33", 0⟩, ⟨"§ 43 a, stk. 1", "A20260084229", "33", 0⟩, ⟨"§ 43 a, stk. 4", "A20260084229", "33", 0⟩, ⟨"§ 59 a, stk. 3", "A20260084229", "33", 0⟩, ⟨"§ 96, stk. 1", "A20260084229", "40 b", 0⟩, ⟨"§ 103, stk. 3", "A20260084229", "41 a", 0⟩, ⟨"§ 103, stk. 3", "A20260084229", "41 b", 0⟩, ⟨"§ 104, stk. 3", "A20260084229", "33", 0⟩, ⟨"§ 107", "A20260084229", "33", 0⟩, ⟨"§ 109, stk. 1", "A20260084229", "33", 0⟩, ⟨"§ 109, stk. 1", "A20260084229", "41", 0⟩, ⟨"§ 110, stk. 4", "A20260084229", "33", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.A20250106529
