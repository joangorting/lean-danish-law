import DkLaw.Basic
import DkLaw.D.A20070019829
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20250174129
import DkLaw.D.A20260066729

namespace DkLaw.C.A20130028429
open DkLaw

def extRefs_A20070019829_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20070019829", "6", 0⟩]
def expectedExtFaults_A20070019829_0 : List ParaFault := []
theorem ext_verified_A20070019829_0 : checkExtParaRefsTo DkLaw.D.A20070019829.law extRefs_A20070019829_0 = expectedExtFaults_A20070019829_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 1 a, stk. 1", "A20250129429", "114", 0⟩, ⟨"§ 1 a, stk. 1", "A20250129429", "114 a", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1 a, stk. 2", "A20250129829", "478", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20250174129_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250174129", "55", 0⟩, ⟨"§ 1, stk. 2", "A20250174129", "56", 0⟩]
def expectedExtFaults_A20250174129_0 : List ParaFault := []
theorem ext_verified_A20250174129_0 : checkExtParaRefsTo DkLaw.D.A20250174129.law extRefs_A20250174129_0 = expectedExtFaults_A20250174129_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 4", "A20260066729", "36", 1⟩, ⟨"§ 8, stk. 1", "A20260066729", "25", 4⟩, ⟨"§ 8, stk. 5", "A20260066729", "25", 0⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

end DkLaw.C.A20130028429
