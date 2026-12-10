import DkLaw.Basic
import DkLaw.D.A20200079930
import DkLaw.D.A20240105129
import DkLaw.D.A20250077430
import DkLaw.D.A20260002229

namespace DkLaw.C.B20220077805
open DkLaw

def extRefs_A20200079930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200079930", "8 c", 0⟩]
def expectedExtFaults_A20200079930_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20200079930 § 8 c", "missing_para"⟩]
theorem ext_verified_A20200079930_0 : checkExtParaRefsTo DkLaw.D.A20200079930.law extRefs_A20200079930_0 = expectedExtFaults_A20200079930_0 := by decide +kernel

def extRefs_A20240105129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240105129", "28", 2⟩, ⟨"Indledning (hjemmel)", "A20240105129", "35", 3⟩]
def expectedExtFaults_A20240105129_0 : List ParaFault := []
theorem ext_verified_A20240105129_0 : checkExtParaRefsTo DkLaw.D.A20240105129.law extRefs_A20240105129_0 = expectedExtFaults_A20240105129_0 := by decide +kernel

def extRefs_A20250077430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250077430", "1 d", 0⟩, ⟨"Indledning (hjemmel)", "A20250077430", "13", 4⟩]
def expectedExtFaults_A20250077430_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20250077430 § 1 d", "missing_para"⟩]
theorem ext_verified_A20250077430_0 : checkExtParaRefsTo DkLaw.D.A20250077430.law extRefs_A20250077430_0 = expectedExtFaults_A20250077430_0 := by decide +kernel

def extRefs_A20260002229_0 : List ExtParaRef := [⟨"§ 55, stk. 1", "A20260002229", "9", 2⟩, ⟨"§ 55, stk. 1", "A20260002229", "9", 3⟩, ⟨"§ 55, stk. 1", "A20260002229", "9", 4⟩]
def expectedExtFaults_A20260002229_0 : List ParaFault := []
theorem ext_verified_A20260002229_0 : checkExtParaRefsTo DkLaw.D.A20260002229.law extRefs_A20260002229_0 = expectedExtFaults_A20260002229_0 := by decide +kernel

end DkLaw.C.B20220077805
