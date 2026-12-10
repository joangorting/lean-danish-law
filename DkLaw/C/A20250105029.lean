import DkLaw.Basic
import DkLaw.D.A19530016930
import DkLaw.D.A20240104029
import DkLaw.D.A20250116429
import DkLaw.D.A20250129829
import DkLaw.D.A20260094029

namespace DkLaw.C.A20250105029
open DkLaw

def extRefs_A19530016930_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A19530016930", "11", 0⟩]
def expectedExtFaults_A19530016930_0 : List ParaFault := []
theorem ext_verified_A19530016930_0 : checkExtParaRefsTo DkLaw.D.A19530016930.law extRefs_A19530016930_0 = expectedExtFaults_A19530016930_0 := by decide +kernel

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 11, stk. 2", "A20240104029", "15 b", 1⟩, ⟨"§ 11, stk. 2", "A20240104029", "15 a", 1⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := [⟨"§ 11, stk. 2", "A20240104029 § 15 b", "repealed_para"⟩, ⟨"§ 11, stk. 2", "A20240104029 § 15 a", "repealed_para"⟩]
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20250116429_0 : List ExtParaRef := [⟨"§ 3 a", "A20250116429", "2 a", 0⟩, ⟨"§ 9, stk. 1", "A20250116429", "9", 1⟩]
def expectedExtFaults_A20250116429_0 : List ParaFault := []
theorem ext_verified_A20250116429_0 : checkExtParaRefsTo DkLaw.D.A20250116429.law extRefs_A20250116429_0 = expectedExtFaults_A20250116429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 15 a, stk. 2", "A20250129829", "832", 2⟩, ⟨"§ 15 a, stk. 2", "A20250129829", "832", 3⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260094029_0 : List ExtParaRef := [⟨"§ 15 a, stk. 3", "A20260094029", "13", 0⟩, ⟨"§ 15 a, stk. 3", "A20260094029", "15", 0⟩]
def expectedExtFaults_A20260094029_0 : List ParaFault := []
theorem ext_verified_A20260094029_0 : checkExtParaRefsTo DkLaw.D.A20260094029.law extRefs_A20260094029_0 = expectedExtFaults_A20260094029_0 := by decide +kernel

end DkLaw.C.A20250105029
