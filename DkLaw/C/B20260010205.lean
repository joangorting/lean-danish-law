import DkLaw.Basic
import DkLaw.D.A20210028530
import DkLaw.D.A20240114929
import DkLaw.D.A20250026529
import DkLaw.D.A20250124329
import DkLaw.D.A20260084229

namespace DkLaw.C.B20260010205
open DkLaw

def extRefs_A20210028530_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20210028530", "44 a", 3⟩, ⟨"§ 1, stk. 2", "A20210028530", "44 a", 4⟩, ⟨"§ 1, stk. 2", "A20210028530", "44 a", 5⟩, ⟨"§ 1, stk. 2", "A20210028530", "44 a", 6⟩]
def expectedExtFaults_A20210028530_0 : List ParaFault := [⟨"§ 1, stk. 2", "A20210028530 § 44 a", "missing_para"⟩, ⟨"§ 1, stk. 2", "A20210028530 § 44 a", "missing_para"⟩, ⟨"§ 1, stk. 2", "A20210028530 § 44 a", "missing_para"⟩, ⟨"§ 1, stk. 2", "A20210028530 § 44 a", "missing_para"⟩]
theorem ext_verified_A20210028530_0 : checkExtParaRefsTo DkLaw.D.A20210028530.law extRefs_A20210028530_0 = expectedExtFaults_A20210028530_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20240114929", "54", 1⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := [⟨"§ 9, stk. 1", "A20240114929 § 54", "repealed_para"⟩]
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20250026529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250026529", "18", 1⟩, ⟨"§ 3, stk. 1", "A20250026529", "18", 1⟩, ⟨"§ 3, stk. 1", "A20250026529", "18", 2⟩, ⟨"§ 7, stk. 1", "A20250026529", "18", 1⟩, ⟨"§ 8, stk. 1", "A20250026529", "18", 4⟩, ⟨"§ 9, stk. 1", "A20250026529", "18", 4⟩, ⟨"Indledning (hjemmel)", "A20250026529", "11 a", 5⟩, ⟨"Indledning (hjemmel)", "A20250026529", "11 b", 0⟩, ⟨"Indledning (hjemmel)", "A20250026529", "18", 5⟩, ⟨"Indledning (hjemmel)", "A20250026529", "20", 0⟩, ⟨"Indledning (hjemmel)", "A20250026529", "22", 0⟩, ⟨"Indledning (hjemmel)", "A20250026529", "30", 2⟩]
def expectedExtFaults_A20250026529_0 : List ParaFault := []
theorem ext_verified_A20250026529_0 : checkExtParaRefsTo DkLaw.D.A20250026529.law extRefs_A20250026529_0 = expectedExtFaults_A20250026529_0 := by decide +kernel

def extRefs_A20250124329_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250124329", "1", 5⟩, ⟨"§ 1, stk. 2", "A20250124329", "1", 6⟩, ⟨"§ 1, stk. 2", "A20250124329", "4", 0⟩, ⟨"§ 1, stk. 2", "A20250124329", "4 c", 0⟩, ⟨"§ 9, stk. 1", "A20250124329", "3 a", 1⟩]
def expectedExtFaults_A20250124329_0 : List ParaFault := []
theorem ext_verified_A20250124329_0 : checkExtParaRefsTo DkLaw.D.A20250124329.law extRefs_A20250124329_0 = expectedExtFaults_A20250124329_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260084229", "28", 4⟩, ⟨"§ 1, stk. 2", "A20260084229", "30", 1⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20260010205
