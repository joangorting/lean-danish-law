import DkLaw.Basic
import DkLaw.D.A20240001229
import DkLaw.D.A20250033129
import DkLaw.D.A20260040229
import DkLaw.D.A20260098429
import DkLaw.D.B20240140305

namespace DkLaw.C.B20250094305
open DkLaw

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 173, stk. 5", "A20240001229", "48", 0⟩, ⟨"§ 173, stk. 5", "A20240001229", "52", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 133, stk. 1", "A20250033129", "55", 0⟩, ⟨"§ 133, stk. 1", "A20250033129", "56", 0⟩, ⟨"§ 145, stk. 1", "A20250033129", "155", 0⟩, ⟨"§ 145, stk. 1", "A20250033129", "198", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 152", "A20260040229", "99 c", 1⟩, ⟨"§ 152", "A20260040229", "99 c", 2⟩, ⟨"§ 152", "A20260040229", "99 c", 3⟩, ⟨"§ 152", "A20260040229", "99 c", 4⟩, ⟨"§ 152", "A20260040229", "99 c", 5⟩, ⟨"§ 152", "A20260040229", "99 c", 6⟩, ⟨"§ 152", "A20260040229", "99 c", 7⟩, ⟨"§ 152", "A20260040229", "99 c", 8⟩, ⟨"§ 152", "A20260040229", "99 c", 9⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 86, stk. 3", "A20260098429", "13 h", 0⟩, ⟨"§ 86, stk. 4", "A20260098429", "13 c", 0⟩, ⟨"§ 86, stk. 4", "A20260098429", "13 h", 0⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

def extRefs_B20240140305_0 : List ExtParaRef := [⟨"§ 125, stk. 2", "B20240140305", "13", 0⟩]
def expectedExtFaults_B20240140305_0 : List ParaFault := [⟨"§ 125, stk. 2", "B20240140305 § 13", "missing_para"⟩]
theorem ext_verified_B20240140305_0 : checkExtParaRefsTo DkLaw.D.B20240140305.law extRefs_B20240140305_0 = expectedExtFaults_B20240140305_0 := by decide +kernel

end DkLaw.C.B20250094305
