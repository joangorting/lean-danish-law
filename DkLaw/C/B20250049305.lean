import DkLaw.Basic
import DkLaw.D.A20230054229
import DkLaw.D.A20240057229
import DkLaw.D.A20240105129
import DkLaw.D.A20260064129
import DkLaw.D.A20260084229

namespace DkLaw.C.B20250049305
open DkLaw

def extRefs_A20230054229_0 : List ExtParaRef := [⟨"§ 2", "A20230054229", "1", 0⟩]
def expectedExtFaults_A20230054229_0 : List ParaFault := []
theorem ext_verified_A20230054229_0 : checkExtParaRefsTo DkLaw.D.A20230054229.law extRefs_A20230054229_0 = expectedExtFaults_A20230054229_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 2", "A20240057229", "34", 2⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20240105129_0 : List ExtParaRef := [⟨"§ 2", "A20240105129", "3", 0⟩]
def expectedExtFaults_A20240105129_0 : List ParaFault := []
theorem ext_verified_A20240105129_0 : checkExtParaRefsTo DkLaw.D.A20240105129.law extRefs_A20240105129_0 = expectedExtFaults_A20240105129_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 2", "A20260064129", "114", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260084229", "15 f", 1⟩, ⟨"§ 1, stk. 1", "A20260084229", "15 f", 2⟩, ⟨"§ 4, stk. 2", "A20260084229", "15 f", 4⟩, ⟨"§ 5", "A20260084229", "15 g", 1⟩, ⟨"§ 5", "A20260084229", "15 g", 2⟩, ⟨"§ 9, stk. 1", "A20260084229", "15 g", 1⟩, ⟨"§ 9, stk. 1", "A20260084229", "15 g", 2⟩, ⟨"§ 10, stk. 1", "A20260084229", "15 g", 1⟩, ⟨"§ 10, stk. 1", "A20260084229", "15 g", 2⟩, ⟨"§ 11, stk. 1", "A20260084229", "15 g", 1⟩, ⟨"§ 11, stk. 1", "A20260084229", "15 g", 2⟩, ⟨"§ 12, stk. 1", "A20260084229", "15 g", 1⟩, ⟨"§ 12, stk. 1", "A20260084229", "15 g", 2⟩, ⟨"§ 14", "A20260084229", "15 g", 1⟩, ⟨"§ 14", "A20260084229", "15 g", 2⟩, ⟨"§ 14", "A20260084229", "15 f", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "15 f", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "15 f", 5⟩, ⟨"Indledning (hjemmel)", "A20260084229", "15 f", 6⟩, ⟨"Indledning (hjemmel)", "A20260084229", "15 g", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "15 h", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "15 h", 4⟩, ⟨"Indledning (hjemmel)", "A20260084229", "15 h", 5⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 2⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20250049305
