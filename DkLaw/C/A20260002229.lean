import DkLaw.Basic
import DkLaw.D.A20240105129
import DkLaw.D.A20240114929
import DkLaw.D.A20250077430
import DkLaw.D.A20260011829

namespace DkLaw.C.A20260002229
open DkLaw

def extRefs_A20240105129_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240105129", "28", 2⟩]
def expectedExtFaults_A20240105129_0 : List ParaFault := []
theorem ext_verified_A20240105129_0 : checkExtParaRefsTo DkLaw.D.A20240105129.law extRefs_A20240105129_0 = expectedExtFaults_A20240105129_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240114929", "56 a", 1⟩, ⟨"§ 5, stk. 1", "A20240114929", "56 a", 2⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20250077430_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20250077430", "1 a", 2⟩, ⟨"§ 5, stk. 1", "A20250077430", "1 b", 2⟩, ⟨"§ 5, stk. 1", "A20250077430", "1 c", 2⟩, ⟨"§ 5, stk. 1", "A20250077430", "1 d", 0⟩, ⟨"§ 5, stk. 1", "A20250077430", "4", 4⟩]
def expectedExtFaults_A20250077430_0 : List ParaFault := [⟨"§ 5, stk. 1", "A20250077430 § 1 a", "missing_para"⟩, ⟨"§ 5, stk. 1", "A20250077430 § 1 b", "missing_para"⟩, ⟨"§ 5, stk. 1", "A20250077430 § 1 c", "missing_para"⟩, ⟨"§ 5, stk. 1", "A20250077430 § 1 d", "missing_para"⟩, ⟨"§ 5, stk. 1", "A20250077430 § 4, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20250077430_0 : checkExtParaRefsTo DkLaw.D.A20250077430.law extRefs_A20250077430_0 = expectedExtFaults_A20250077430_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260011829", "67", 1⟩, ⟨"§ 5, stk. 1", "A20260011829", "31", 2⟩, ⟨"§ 5, stk. 1", "A20260011829", "50", 2⟩, ⟨"§ 5, stk. 1", "A20260011829", "68", 0⟩, ⟨"§ 5, stk. 1", "A20260011829", "81 a", 0⟩, ⟨"§ 5, stk. 1", "A20260011829", "84", 1⟩, ⟨"§ 5, stk. 1", "A20260011829", "85", 1⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.A20260002229
