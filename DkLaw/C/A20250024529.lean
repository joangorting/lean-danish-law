import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20230069029
import DkLaw.D.A20240014729
import DkLaw.D.A20240123029
import DkLaw.D.A20250129829
import DkLaw.D.A20260084229

namespace DkLaw.C.A20250024529
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 18, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 18, stk. 3", "A20160171530", "3", 1⟩, ⟨"§ 18 a, stk. 5", "A20160171530", "21", 2⟩, ⟨"§ 18 a, stk. 5", "A20160171530", "21", 3⟩, ⟨"§ 18 a, stk. 5", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20230069029_0 : List ExtParaRef := [⟨"§ 3, stk. 8", "A20230069029", "38", 0⟩, ⟨"§ 3, stk. 8", "A20230069029", "11", 1⟩, ⟨"§ 3, stk. 8", "A20230069029", "39 a", 0⟩, ⟨"§ 5, stk. 5", "A20230069029", "3", 8⟩, ⟨"§ 5, stk. 5", "A20230069029", "39 a", 0⟩, ⟨"§ 5, stk. 5", "A20230069029", "38", 0⟩, ⟨"§ 5, stk. 5", "A20230069029", "11", 1⟩]
def expectedExtFaults_A20230069029_0 : List ParaFault := [⟨"§ 5, stk. 5", "A20230069029 § 3, stk. 8", "stk_out_of_range"⟩]
theorem ext_verified_A20230069029_0 : checkExtParaRefsTo DkLaw.D.A20230069029.law extRefs_A20230069029_0 = expectedExtFaults_A20230069029_0 := by decide +kernel

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 16 b, stk. 4", "A20240014729", "26", 0⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

def extRefs_A20240123029_0 : List ExtParaRef := [⟨"§ 16 b, stk. 1", "A20240123029", "20 c", 0⟩, ⟨"§ 16 b, stk. 4", "A20240123029", "20 b", 0⟩]
def expectedExtFaults_A20240123029_0 : List ParaFault := []
theorem ext_verified_A20240123029_0 : checkExtParaRefsTo DkLaw.D.A20240123029.law extRefs_A20240123029_0 = expectedExtFaults_A20240123029_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 19 d, stk. 1", "A20250129829", "997", 3⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 13, stk. 2", "A20260084229", "18", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.A20250024529
