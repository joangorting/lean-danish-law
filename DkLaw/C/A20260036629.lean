import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20260038129
import DkLaw.D.A20260042029
import DkLaw.D.A20260044029
import DkLaw.D.A20260062429
import DkLaw.D.A20260062929
import DkLaw.D.A20260087029

namespace DkLaw.C.A20260036629
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 42, stk. 3", "A20120010129", "2", 1⟩, ⟨"§ 42, stk. 4", "A20120010129", "9", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 53, stk. 4", "A20260038129", "5", 2⟩, ⟨"§ 53, stk. 4", "A20260038129", "5", 3⟩, ⟨"§ 53, stk. 4", "A20260038129", "5 a", 2⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

def extRefs_A20260042029_0 : List ExtParaRef := [⟨"§ 47 b", "A20260042029", "23", 0⟩]
def expectedExtFaults_A20260042029_0 : List ParaFault := []
theorem ext_verified_A20260042029_0 : checkExtParaRefsTo DkLaw.D.A20260042029.law extRefs_A20260042029_0 = expectedExtFaults_A20260042029_0 := by decide +kernel

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"§ 5, stk. 4", "A20260044029", "3", 1⟩, ⟨"§ 5, stk. 4", "A20260044029", "3", 2⟩, ⟨"§ 12 b", "A20260044029", "15 c", 0⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

def extRefs_A20260062429_0 : List ExtParaRef := [⟨"§ 11 k, stk. 1", "A20260062429", "14", 0⟩, ⟨"§ 11 k, stk. 1", "A20260062429", "14 b", 0⟩, ⟨"§ 46, stk. 2", "A20260062429", "67", 1⟩, ⟨"§ 46, stk. 3", "A20260062429", "60", 0⟩, ⟨"§ 47 a, stk. 1", "A20260062429", "65", 2⟩, ⟨"§ 47 a, stk. 1", "A20260062429", "65", 3⟩, ⟨"§ 47 a, stk. 2", "A20260062429", "65", 4⟩, ⟨"§ 52, stk. 1", "A20260062429", "70", 2⟩, ⟨"§ 53, stk. 4", "A20260062429", "7", 1⟩, ⟨"§ 53, stk. 4", "A20260062429", "9", 1⟩, ⟨"§ 53, stk. 4", "A20260062429", "11", 0⟩, ⟨"§ 53, stk. 4", "A20260062429", "12", 1⟩, ⟨"§ 53, stk. 4", "A20260062429", "12", 3⟩]
def expectedExtFaults_A20260062429_0 : List ParaFault := [⟨"§ 11 k, stk. 1", "A20260062429 § 14 b", "missing_para"⟩]
theorem ext_verified_A20260062429_0 : checkExtParaRefsTo DkLaw.D.A20260062429.law extRefs_A20260062429_0 = expectedExtFaults_A20260062429_0 := by decide +kernel

def extRefs_A20260062929_0 : List ExtParaRef := [⟨"§ 30 a, stk. 1", "A20260062929", "2", 2⟩, ⟨"§ 34 a, stk. 1", "A20260062929", "27", 1⟩, ⟨"§ 48, stk. 1", "A20260062929", "5", 1⟩]
def expectedExtFaults_A20260062929_0 : List ParaFault := []
theorem ext_verified_A20260062929_0 : checkExtParaRefsTo DkLaw.D.A20260062929.law extRefs_A20260062929_0 = expectedExtFaults_A20260062929_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 1, stk. 8", "A20260087029", "22 a", 1⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := [⟨"§ 1, stk. 8", "A20260087029 § 22 a", "repealed_para"⟩]
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.A20260036629
