import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20230054229
import DkLaw.D.A20240032729
import DkLaw.D.A20240105129
import DkLaw.D.A20250077430
import DkLaw.D.A20260011829
import DkLaw.D.A20260064129

namespace DkLaw.C.B20260115005
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 12", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20230054229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230054229", "18", 1⟩]
def expectedExtFaults_A20230054229_0 : List ParaFault := []
theorem ext_verified_A20230054229_0 : checkExtParaRefsTo DkLaw.D.A20230054229.law extRefs_A20230054229_0 = expectedExtFaults_A20230054229_0 := by decide +kernel

def extRefs_A20240032729_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20240032729", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20240032729", "10", 0⟩]
def expectedExtFaults_A20240032729_0 : List ParaFault := []
theorem ext_verified_A20240032729_0 : checkExtParaRefsTo DkLaw.D.A20240032729.law extRefs_A20240032729_0 = expectedExtFaults_A20240032729_0 := by decide +kernel

def extRefs_A20240105129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240105129", "33", 0⟩]
def expectedExtFaults_A20240105129_0 : List ParaFault := []
theorem ext_verified_A20240105129_0 : checkExtParaRefsTo DkLaw.D.A20240105129.law extRefs_A20240105129_0 = expectedExtFaults_A20240105129_0 := by decide +kernel

def extRefs_A20250077430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250077430", "24", 1⟩, ⟨"Indledning (hjemmel)", "A20250077430", "24", 3⟩, ⟨"Indledning (hjemmel)", "A20250077430", "25", 0⟩, ⟨"Indledning (hjemmel)", "A20250077430", "26", 0⟩]
def expectedExtFaults_A20250077430_0 : List ParaFault := []
theorem ext_verified_A20250077430_0 : checkExtParaRefsTo DkLaw.D.A20250077430.law extRefs_A20250077430_0 = expectedExtFaults_A20250077430_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 22", "A20260011829", "129", 3⟩, ⟨"§ 23", "A20260011829", "60 d", 0⟩, ⟨"§ 24", "A20260011829", "66 a", 4⟩, ⟨"§ 25", "A20260011829", "63", 7⟩, ⟨"§ 25", "A20260011829", "129 b", 5⟩, ⟨"§ 26", "A20260011829", "60 a", 11⟩, ⟨"§ 26", "A20260011829", "129", 4⟩, ⟨"Indledning (hjemmel)", "A20260011829", "60 e", 5⟩, ⟨"Indledning (hjemmel)", "A20260011829", "88 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "89", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "92 o", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "92 o", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "124 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "124 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "124 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260011829", "124 c", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "124 q", 0⟩, ⟨"Indledning (hjemmel)", "A20260011829", "132 a", 12⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 20", "A20260064129", "114", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20260115005
