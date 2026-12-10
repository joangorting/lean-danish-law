import DkLaw.Basic
import DkLaw.D.A19530016930
import DkLaw.D.A20240104029
import DkLaw.D.A20250037029
import DkLaw.D.A20250053729
import DkLaw.D.A20250105029
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.A20250116429
open DkLaw

def extRefs_A19530016930_0 : List ExtParaRef := [⟨"§ 15, stk. 1", "A19530016930", "11", 0⟩]
def expectedExtFaults_A19530016930_0 : List ParaFault := []
theorem ext_verified_A19530016930_0 : checkExtParaRefsTo DkLaw.D.A19530016930.law extRefs_A19530016930_0 = expectedExtFaults_A19530016930_0 := by decide +kernel

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "A20240104029", "15 b", 1⟩, ⟨"§ 12, stk. 2", "A20240104029", "15 a", 1⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := [⟨"§ 12, stk. 2", "A20240104029 § 15 b", "repealed_para"⟩, ⟨"§ 12, stk. 2", "A20240104029 § 15 a", "repealed_para"⟩]
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20250037029_0 : List ExtParaRef := [⟨"§ 4, stk. 9", "A20250037029", "2", 0⟩, ⟨"§ 20 a, stk. 1", "A20250037029", "5", 0⟩, ⟨"§ 20 a, stk. 2", "A20250037029", "29", 1⟩]
def expectedExtFaults_A20250037029_0 : List ParaFault := []
theorem ext_verified_A20250037029_0 : checkExtParaRefsTo DkLaw.D.A20250037029.law extRefs_A20250037029_0 = expectedExtFaults_A20250037029_0 := by decide +kernel

def extRefs_A20250053729_0 : List ExtParaRef := [⟨"§ 15, stk. 1", "A20250053729", "20", 3⟩]
def expectedExtFaults_A20250053729_0 : List ParaFault := []
theorem ext_verified_A20250053729_0 : checkExtParaRefsTo DkLaw.D.A20250053729.law extRefs_A20250053729_0 = expectedExtFaults_A20250053729_0 := by decide +kernel

def extRefs_A20250105029_0 : List ExtParaRef := [⟨"§ 4, stk. 8", "A20250105029", "1", 2⟩, ⟨"§ 21, stk. 6", "A20250105029", "3 a", 0⟩]
def expectedExtFaults_A20250105029_0 : List ParaFault := []
theorem ext_verified_A20250105029_0 : checkExtParaRefsTo DkLaw.D.A20250105029.law extRefs_A20250105029_0 = expectedExtFaults_A20250105029_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 23, stk. 4", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 23 a, stk. 2", "A20250129829", "895", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20250116429
