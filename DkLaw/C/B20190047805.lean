import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20230049429
import DkLaw.D.A20260042029
import DkLaw.D.A20260065829

namespace DkLaw.C.B20190047805
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 22, stk. 1", "A20120010129", "3", 0⟩, ⟨"§ 28", "A20120010129", "9", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20230049429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230049429", "26", 1⟩, ⟨"§ 1, stk. 2", "A20230049429", "26", 2⟩, ⟨"§ 1, stk. 3", "A20230049429", "26", 3⟩, ⟨"§ 1, stk. 3", "A20230049429", "26", 4⟩, ⟨"§ 1, stk. 4", "A20230049429", "26", 4⟩, ⟨"§ 2, stk. 1", "A20230049429", "1", 2⟩, ⟨"§ 3, stk. 1", "A20230049429", "45", 0⟩, ⟨"§ 11, stk. 1", "A20230049429", "1", 0⟩, ⟨"§ 11, stk. 1", "A20230049429", "8", 0⟩, ⟨"§ 11, stk. 2", "A20230049429", "7", 0⟩, ⟨"§ 36, stk. 1", "A20230049429", "57", 1⟩, ⟨"§ 39", "A20230049429", "25", 3⟩, ⟨"Indledning (hjemmel)", "A20230049429", "12", 6⟩]
def expectedExtFaults_A20230049429_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20230049429 § 26", "missing_para"⟩, ⟨"§ 1, stk. 2", "A20230049429 § 26", "missing_para"⟩, ⟨"§ 1, stk. 3", "A20230049429 § 26", "missing_para"⟩, ⟨"§ 1, stk. 3", "A20230049429 § 26", "missing_para"⟩, ⟨"§ 1, stk. 4", "A20230049429 § 26", "missing_para"⟩, ⟨"§ 3, stk. 1", "A20230049429 § 45", "missing_para"⟩, ⟨"§ 36, stk. 1", "A20230049429 § 57", "missing_para"⟩, ⟨"§ 39", "A20230049429 § 25", "missing_para"⟩]
theorem ext_verified_A20230049429_0 : checkExtParaRefsTo DkLaw.D.A20230049429.law extRefs_A20230049429_0 = expectedExtFaults_A20230049429_0 := by decide +kernel

def extRefs_A20260042029_0 : List ExtParaRef := [⟨"§ 19, stk. 5", "A20260042029", "18", 0⟩, ⟨"§ 43", "A20260042029", "18", 4⟩]
def expectedExtFaults_A20260042029_0 : List ParaFault := []
theorem ext_verified_A20260042029_0 : checkExtParaRefsTo DkLaw.D.A20260042029.law extRefs_A20260042029_0 = expectedExtFaults_A20260042029_0 := by decide +kernel

def extRefs_A20260065829_0 : List ExtParaRef := [⟨"§ 10", "A20260065829", "15", 3⟩, ⟨"§ 10", "A20260065829", "39", 3⟩, ⟨"§ 12, stk. 1", "A20260065829", "26", 0⟩, ⟨"§ 12, stk. 1", "A20260065829", "28", 0⟩, ⟨"§ 35, stk. 1", "A20260065829", "46", 1⟩]
def expectedExtFaults_A20260065829_0 : List ParaFault := []
theorem ext_verified_A20260065829_0 : checkExtParaRefsTo DkLaw.D.A20260065829.law extRefs_A20260065829_0 = expectedExtFaults_A20260065829_0 := by decide +kernel

end DkLaw.C.B20190047805
