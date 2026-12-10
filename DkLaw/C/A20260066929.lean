import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20250129829
import DkLaw.D.A20260064229
import DkLaw.D.A20260066229

namespace DkLaw.C.A20260066929
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 14", "A20210112229", "5", 0⟩, ⟨"§ 14", "A20210112229", "6", 0⟩, ⟨"§ 18, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 18, stk. 1", "A20210112229", "6", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 11, stk. 5", "A20250129829", "475 b", 4⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 9, stk. 3", "A20260064229", "47", 1⟩, ⟨"§ 9, stk. 4", "A20260064229", "43", 1⟩, ⟨"§ 9, stk. 4", "A20260064229", "47", 1⟩, ⟨"§ 10, stk. 1", "A20260064229", "72", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260066229_0 : List ExtParaRef := [⟨"§ 32 a, stk. 2", "A20260066229", "7 a", 5⟩]
def expectedExtFaults_A20260066229_0 : List ParaFault := []
theorem ext_verified_A20260066229_0 : checkExtParaRefsTo DkLaw.D.A20260066229.law extRefs_A20260066229_0 = expectedExtFaults_A20260066229_0 := by decide +kernel

end DkLaw.C.A20260066929
