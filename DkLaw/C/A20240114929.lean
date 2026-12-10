import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20190112129
import DkLaw.D.A20240043529
import DkLaw.D.A20240092329
import DkLaw.D.A20250026529
import DkLaw.D.A20260084229

namespace DkLaw.C.A20240114929
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 75, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 75, stk. 2", "A20160171530", "3", 1⟩, ⟨"§ 75, stk. 3", "A20160171530", "21", 2⟩, ⟨"§ 75, stk. 3", "A20160171530", "21", 3⟩, ⟨"§ 75, stk. 3", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20190112129_0 : List ExtParaRef := [⟨"§ 65, stk. 5", "A20190112129", "10", 0⟩, ⟨"§ 65 a, stk. 5", "A20190112129", "10", 0⟩, ⟨"§ 67, stk. 3", "A20190112129", "10", 0⟩]
def expectedExtFaults_A20190112129_0 : List ParaFault := []
theorem ext_verified_A20190112129_0 : checkExtParaRefsTo DkLaw.D.A20190112129.law extRefs_A20190112129_0 = expectedExtFaults_A20190112129_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20240043529", "105", 0⟩, ⟨"§ 9, stk. 1", "A20240043529", "106", 0⟩, ⟨"§ 9, stk. 2", "A20240043529", "123", 0⟩, ⟨"§ 13 d, stk. 3", "A20240043529", "119", 0⟩, ⟨"§ 13 f, stk. 3", "A20240043529", "119", 0⟩, ⟨"§ 40, stk. 3", "A20240043529", "100", 0⟩, ⟨"§ 40, stk. 3", "A20240043529", "102", 0⟩, ⟨"§ 42, stk. 1", "A20240043529", "105", 0⟩, ⟨"§ 42, stk. 1", "A20240043529", "106", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240092329_0 : List ExtParaRef := [⟨"§ 68", "A20240092329", "7", 0⟩, ⟨"§ 68", "A20240092329", "11", 0⟩, ⟨"§ 68 a, stk. 3", "A20240092329", "7", 0⟩, ⟨"§ 68 a, stk. 3", "A20240092329", "10", 0⟩, ⟨"§ 68 a, stk. 3", "A20240092329", "11", 0⟩, ⟨"§ 68 g, stk. 4", "A20240092329", "52", 0⟩]
def expectedExtFaults_A20240092329_0 : List ParaFault := []
theorem ext_verified_A20240092329_0 : checkExtParaRefsTo DkLaw.D.A20240092329.law extRefs_A20240092329_0 = expectedExtFaults_A20240092329_0 := by decide +kernel

def extRefs_A20250026529_0 : List ExtParaRef := [⟨"§ 46, stk. 1", "A20250026529", "2", 1⟩, ⟨"§ 46, stk. 3", "A20250026529", "2", 1⟩, ⟨"§ 46 a, stk. 1", "A20250026529", "2", 1⟩, ⟨"§ 47, stk. 2", "A20250026529", "2", 1⟩, ⟨"§ 52 a, stk. 1", "A20250026529", "6", 0⟩, ⟨"§ 52 a, stk. 1", "A20250026529", "6 a", 0⟩, ⟨"§ 52 a, stk. 1", "A20250026529", "21", 0⟩, ⟨"§ 53, stk. 1", "A20250026529", "6", 0⟩, ⟨"§ 53, stk. 1", "A20250026529", "6 a", 0⟩, ⟨"§ 53, stk. 2", "A20250026529", "2", 1⟩, ⟨"§ 53 a, stk. 1", "A20250026529", "2", 1⟩, ⟨"§ 53 a, stk. 2", "A20250026529", "2", 1⟩]
def expectedExtFaults_A20250026529_0 : List ParaFault := []
theorem ext_verified_A20250026529_0 : checkExtParaRefsTo DkLaw.D.A20250026529.law extRefs_A20250026529_0 = expectedExtFaults_A20250026529_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 52 a, stk. 1", "A20260084229", "64 c", 0⟩, ⟨"§ 52 a, stk. 1", "A20260084229", "64 d", 1⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := [⟨"§ 52 a, stk. 1", "A20260084229 § 64 d", "missing_para"⟩]
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.A20240114929
