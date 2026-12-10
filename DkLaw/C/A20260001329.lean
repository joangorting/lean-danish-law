import DkLaw.Basic
import DkLaw.D.A20240057229
import DkLaw.D.A20240105029
import DkLaw.D.A20250020629
import DkLaw.D.A20250103129
import DkLaw.D.A20250113529
import DkLaw.D.A20250129829
import DkLaw.D.A20260064129
import DkLaw.D.A20260066329
import DkLaw.D.A20260084229

namespace DkLaw.C.A20260001329
open DkLaw

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 65 d, stk. 2", "A20240057229", "19", 0⟩, ⟨"§ 65 d, stk. 2", "A20240057229", "20", 0⟩, ⟨"§ 65 d, stk. 2", "A20240057229", "21", 1⟩, ⟨"§ 65 d, stk. 2", "A20240057229", "43", 0⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20240105029_0 : List ExtParaRef := [⟨"§ 65 d, stk. 2", "A20240105029", "57", 0⟩]
def expectedExtFaults_A20240105029_0 : List ParaFault := []
theorem ext_verified_A20240105029_0 : checkExtParaRefsTo DkLaw.D.A20240105029.law extRefs_A20240105029_0 = expectedExtFaults_A20240105029_0 := by decide +kernel

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 60 a, stk. 1", "A20250020629", "1 a", 1⟩, ⟨"§ 60 b, stk. 1", "A20250020629", "16 a", 4⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := [⟨"§ 60 b, stk. 1", "A20250020629 § 16 a", "missing_para"⟩]
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

def extRefs_A20250103129_0 : List ExtParaRef := [⟨"§ 16 a, stk. 8", "A20250103129", "11", 4⟩]
def expectedExtFaults_A20250103129_0 : List ParaFault := []
theorem ext_verified_A20250103129_0 : checkExtParaRefsTo DkLaw.D.A20250103129.law extRefs_A20250103129_0 = expectedExtFaults_A20250103129_0 := by decide +kernel

def extRefs_A20250113529_0 : List ExtParaRef := [⟨"§ 50 b, stk. 3", "A20250113529", "101", 3⟩, ⟨"§ 50 b, stk. 3", "A20250113529", "101", 8⟩, ⟨"§ 50 b, stk. 3", "A20250113529", "101", 9⟩, ⟨"§ 66 b, stk. 5", "A20250113529", "4", 1⟩, ⟨"§ 66 b, stk. 5", "A20250113529", "4", 2⟩]
def expectedExtFaults_A20250113529_0 : List ParaFault := []
theorem ext_verified_A20250113529_0 : checkExtParaRefsTo DkLaw.D.A20250113529.law extRefs_A20250113529_0 = expectedExtFaults_A20250113529_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 49, stk. 4", "A20250129829", "1018", 0⟩, ⟨"§ 56, stk. 4", "A20250129829", "1018", 0⟩, ⟨"§ 66 a, stk. 3", "A20250129829", "1018", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 65 d, stk. 2", "A20260064129", "7", 0⟩, ⟨"§ 65 d, stk. 2", "A20260064129", "19", 0⟩, ⟨"§ 65 d, stk. 2", "A20260064129", "63", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 65 d, stk. 2", "A20260064129 § 7", "repealed_para"⟩, ⟨"§ 65 d, stk. 2", "A20260064129 § 19", "missing_para"⟩, ⟨"§ 65 d, stk. 2", "A20260064129 § 63", "missing_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260066329_0 : List ExtParaRef := [⟨"§ 16 f", "A20260066329", "18", 1⟩, ⟨"§ 16 f", "A20260066329", "18", 2⟩]
def expectedExtFaults_A20260066329_0 : List ParaFault := []
theorem ext_verified_A20260066329_0 : checkExtParaRefsTo DkLaw.D.A20260066329.law extRefs_A20260066329_0 = expectedExtFaults_A20260066329_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 65 d, stk. 2", "A20260084229", "42", 0⟩, ⟨"§ 65 d, stk. 2", "A20260084229", "16", 0⟩, ⟨"§ 65 d, stk. 2", "A20260084229", "18", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.A20260001329
