import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20240028929
import DkLaw.D.A20240142029
import DkLaw.D.A20250105429
import DkLaw.D.A20250129829
import DkLaw.D.A20260066229

namespace DkLaw.C.A20230101029
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 38, stk. 2", "A20210112229", "6", 0⟩, ⟨"§ 42, stk. 2", "A20210112229", "6", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20240028929_0 : List ExtParaRef := [⟨"§ 29, stk. 2", "A20240028929", "13", 4⟩]
def expectedExtFaults_A20240028929_0 : List ParaFault := [⟨"§ 29, stk. 2", "A20240028929 § 13, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20240028929_0 : checkExtParaRefsTo DkLaw.D.A20240028929.law extRefs_A20240028929_0 = expectedExtFaults_A20240028929_0 := by decide +kernel

def extRefs_A20240142029_0 : List ExtParaRef := [⟨"§ 29, stk. 2", "A20240142029", "10", 0⟩]
def expectedExtFaults_A20240142029_0 : List ParaFault := []
theorem ext_verified_A20240142029_0 : checkExtParaRefsTo DkLaw.D.A20240142029.law extRefs_A20240142029_0 = expectedExtFaults_A20240142029_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 10, stk. 3", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 58, stk. 2", "A20250129829", "834", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260066229_0 : List ExtParaRef := [⟨"§ 8, stk. 4", "A20260066229", "17", 1⟩, ⟨"§ 8, stk. 4", "A20260066229", "18 a", 2⟩, ⟨"§ 8, stk. 4", "A20260066229", "26", 1⟩, ⟨"§ 8, stk. 5", "A20260066229", "17", 1⟩, ⟨"§ 8, stk. 5", "A20260066229", "26", 1⟩, ⟨"§ 8, stk. 5", "A20260066229", "18 a", 2⟩]
def expectedExtFaults_A20260066229_0 : List ParaFault := []
theorem ext_verified_A20260066229_0 : checkExtParaRefsTo DkLaw.D.A20260066229.law extRefs_A20260066229_0 = expectedExtFaults_A20260066229_0 := by decide +kernel

end DkLaw.C.A20230101029
