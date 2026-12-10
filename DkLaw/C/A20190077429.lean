import DkLaw.Basic
import DkLaw.D.A20210180829
import DkLaw.D.A20240116229
import DkLaw.D.A20250108029
import DkLaw.D.A20260066329

namespace DkLaw.C.A20190077429
open DkLaw

def extRefs_A20210180829_0 : List ExtParaRef := [⟨"§ 43, stk. 2", "A20210180829", "78", 0⟩]
def expectedExtFaults_A20210180829_0 : List ParaFault := []
theorem ext_verified_A20210180829_0 : checkExtParaRefsTo DkLaw.D.A20210180829.law extRefs_A20210180829_0 = expectedExtFaults_A20210180829_0 := by decide +kernel

def extRefs_A20240116229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240116229", "64", 0⟩]
def expectedExtFaults_A20240116229_0 : List ParaFault := []
theorem ext_verified_A20240116229_0 : checkExtParaRefsTo DkLaw.D.A20240116229.law extRefs_A20240116229_0 = expectedExtFaults_A20240116229_0 := by decide +kernel

def extRefs_A20250108029_0 : List ExtParaRef := [⟨"§ 36, stk. 2", "A20250108029", "26", 0⟩, ⟨"§ 36, stk. 2", "A20250108029", "26 a", 0⟩]
def expectedExtFaults_A20250108029_0 : List ParaFault := []
theorem ext_verified_A20250108029_0 : checkExtParaRefsTo DkLaw.D.A20250108029.law extRefs_A20250108029_0 = expectedExtFaults_A20250108029_0 := by decide +kernel

def extRefs_A20260066329_0 : List ExtParaRef := [⟨"§ 56, stk. 3", "A20260066329", "50", 0⟩]
def expectedExtFaults_A20260066329_0 : List ParaFault := []
theorem ext_verified_A20260066329_0 : checkExtParaRefsTo DkLaw.D.A20260066329.law extRefs_A20260066329_0 = expectedExtFaults_A20260066329_0 := by decide +kernel

end DkLaw.C.A20190077429
