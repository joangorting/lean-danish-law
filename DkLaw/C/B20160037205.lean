import DkLaw.Basic
import DkLaw.D.A20190127029
import DkLaw.D.A20210173629
import DkLaw.D.A20250129429
import DkLaw.D.A20250174129
import DkLaw.D.A20260002329
import DkLaw.D.A20260044229
import DkLaw.D.A20260084229

namespace DkLaw.C.B20160037205
open DkLaw

def extRefs_A20190127029_0 : List ExtParaRef := [⟨"§ 29, stk. 4", "A20190127029", "23", 3⟩, ⟨"§ 29, stk. 4", "A20190127029", "11", 4⟩, ⟨"§ 29, stk. 4", "A20190127029", "11", 5⟩, ⟨"§ 29, stk. 4", "A20190127029", "11", 6⟩, ⟨"§ 29, stk. 4", "A20190127029", "12", 1⟩, ⟨"§ 29, stk. 4", "A20190127029", "12", 2⟩, ⟨"§ 29, stk. 4", "A20190127029", "12", 3⟩, ⟨"Indledning (hjemmel)", "A20190127029", "23", 1⟩, ⟨"Indledning (hjemmel)", "A20190127029", "23", 3⟩]
def expectedExtFaults_A20190127029_0 : List ParaFault := [⟨"§ 29, stk. 4", "A20190127029 § 11, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A20190127029_0 : checkExtParaRefsTo DkLaw.D.A20190127029.law extRefs_A20190127029_0 = expectedExtFaults_A20190127029_0 := by decide +kernel

def extRefs_A20210173629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210173629", "1", 6⟩]
def expectedExtFaults_A20210173629_0 : List ParaFault := []
theorem ext_verified_A20210173629_0 : checkExtParaRefsTo DkLaw.D.A20210173629.law extRefs_A20210173629_0 = expectedExtFaults_A20210173629_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 4", "A20250129429", "114", 1⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250174129_0 : List ExtParaRef := [⟨"§ 4", "A20250174129", "6", 2⟩, ⟨"§ 4", "A20250174129", "6", 3⟩, ⟨"§ 6, stk. 1", "A20250174129", "34", 1⟩, ⟨"§ 6, stk. 2", "A20250174129", "33", 1⟩, ⟨"§ 6, stk. 3", "A20250174129", "33", 1⟩, ⟨"§ 6, stk. 4", "A20250174129", "33", 1⟩, ⟨"§ 26", "A20250174129", "34", 1⟩, ⟨"§ 29, stk. 2", "A20250174129", "70", 4⟩, ⟨"§ 29, stk. 2", "A20250174129", "7", 1⟩, ⟨"§ 29, stk. 2", "A20250174129", "7", 2⟩, ⟨"§ 29, stk. 2", "A20250174129", "7", 3⟩, ⟨"§ 29, stk. 2", "A20250174129", "12", 1⟩, ⟨"§ 29, stk. 2", "A20250174129", "12", 2⟩, ⟨"§ 29, stk. 2", "A20250174129", "12", 3⟩, ⟨"Indledning (hjemmel)", "A20250174129", "36", 2⟩, ⟨"Indledning (hjemmel)", "A20250174129", "70", 4⟩]
def expectedExtFaults_A20250174129_0 : List ParaFault := [⟨"§ 4", "A20250174129 § 6, stk. 2", "stk_out_of_range"⟩, ⟨"§ 4", "A20250174129 § 6, stk. 3", "stk_out_of_range"⟩, ⟨"§ 29, stk. 2", "A20250174129 § 7, stk. 2", "stk_out_of_range"⟩, ⟨"§ 29, stk. 2", "A20250174129 § 7, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20250174129_0 : checkExtParaRefsTo DkLaw.D.A20250174129.law extRefs_A20250174129_0 = expectedExtFaults_A20250174129_0 := by decide +kernel

def extRefs_A20260002329_0 : List ExtParaRef := [⟨"§ 29, stk. 3", "A20260002329", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20260002329", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20260002329", "3 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260002329", "7", 2⟩]
def expectedExtFaults_A20260002329_0 : List ParaFault := []
theorem ext_verified_A20260002329_0 : checkExtParaRefsTo DkLaw.D.A20260002329.law extRefs_A20260002329_0 = expectedExtFaults_A20260002329_0 := by decide +kernel

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260044229", "74", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "78 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260044229", "80", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 4", "A20260084229", "100", 0⟩, ⟨"§ 8, stk. 1", "A20260084229", "33", 1⟩, ⟨"§ 8, stk. 4", "A20260084229", "33", 0⟩, ⟨"§ 13, stk. 6", "A20260084229", "33", 2⟩, ⟨"§ 26", "A20260084229", "33", 1⟩, ⟨"§ 29, stk. 1", "A20260084229", "110", 3⟩, ⟨"§ 32, stk. 1", "A20260084229", "33", 0⟩, ⟨"§ 32, stk. 2", "A20260084229", "33", 0⟩, ⟨"§ 33, stk. 2", "A20260084229", "33", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "33", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "35", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "35 d", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "39", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "39", 4⟩, ⟨"Indledning (hjemmel)", "A20260084229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "73", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "73", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "89 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20160037205
