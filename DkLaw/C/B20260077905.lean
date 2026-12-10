import DkLaw.Basic
import DkLaw.D.A20120035430
import DkLaw.D.A20230000429
import DkLaw.D.A20230027129
import DkLaw.D.A20230146129
import DkLaw.D.A20230176730
import DkLaw.D.A20240019929
import DkLaw.D.A20240020029
import DkLaw.D.A20240061230
import DkLaw.D.A20240103129
import DkLaw.D.A20240145230
import DkLaw.D.A20250025830
import DkLaw.D.A20250128629
import DkLaw.D.A20260039029
import DkLaw.D.A20260042829
import DkLaw.D.A20260043829
import DkLaw.D.A20260046529
import DkLaw.D.A20260054429
import DkLaw.D.A20260084229
import DkLaw.D.B20170152005

namespace DkLaw.C.B20260077905
open DkLaw

def extRefs_A20120035430_0 : List ExtParaRef := [⟨"§ 1, stk. 7", "A20120035430", "6", 0⟩, ⟨"§ 1, stk. 7", "A20120035430", "14", 1⟩, ⟨"§ 1, stk. 7", "A20120035430", "5", 1⟩, ⟨"§ 5, stk. 1", "A20120035430", "6", 0⟩, ⟨"§ 5, stk. 1", "A20120035430", "14", 1⟩, ⟨"§ 5, stk. 1", "A20120035430", "5", 1⟩, ⟨"§ 5, stk. 6", "A20120035430", "14", 1⟩]
def expectedExtFaults_A20120035430_0 : List ParaFault := []
theorem ext_verified_A20120035430_0 : checkExtParaRefsTo DkLaw.D.A20120035430.law extRefs_A20120035430_0 = expectedExtFaults_A20120035430_0 := by decide +kernel

def extRefs_A20230000429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230000429", "18 a", 0⟩]
def expectedExtFaults_A20230000429_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20230000429 § 18 a", "missing_para"⟩]
theorem ext_verified_A20230000429_0 : checkExtParaRefsTo DkLaw.D.A20230000429.law extRefs_A20230000429_0 = expectedExtFaults_A20230000429_0 := by decide +kernel

def extRefs_A20230027129_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20230027129", "4", 2⟩, ⟨"§ 1, stk. 4", "A20230027129", "4", 3⟩, ⟨"§ 1, stk. 4", "A20230027129", "4 a", 0⟩, ⟨"§ 1, stk. 4", "A20230027129", "4 b", 0⟩, ⟨"§ 12", "A20230027129", "2", 2⟩, ⟨"§ 12", "A20230027129", "2", 3⟩, ⟨"§ 13", "A20230027129", "2", 2⟩, ⟨"§ 13", "A20230027129", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20230027129", "4 d", 3⟩, ⟨"Indledning (hjemmel)", "A20230027129", "21", 2⟩]
def expectedExtFaults_A20230027129_0 : List ParaFault := []
theorem ext_verified_A20230027129_0 : checkExtParaRefsTo DkLaw.D.A20230027129.law extRefs_A20230027129_0 = expectedExtFaults_A20230027129_0 := by decide +kernel

def extRefs_A20230146129_0 : List ExtParaRef := [⟨"§ 10, stk. 3", "A20230146129", "5", 0⟩, ⟨"§ 10, stk. 3", "A20230146129", "23", 0⟩, ⟨"Indledning (hjemmel)", "A20230146129", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20230146129", "5", 4⟩, ⟨"Indledning (hjemmel)", "A20230146129", "25", 3⟩]
def expectedExtFaults_A20230146129_0 : List ParaFault := []
theorem ext_verified_A20230146129_0 : checkExtParaRefsTo DkLaw.D.A20230146129.law extRefs_A20230146129_0 = expectedExtFaults_A20230146129_0 := by decide +kernel

def extRefs_A20230176730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230176730", "21", 1⟩]
def expectedExtFaults_A20230176730_0 : List ParaFault := []
theorem ext_verified_A20230176730_0 : checkExtParaRefsTo DkLaw.D.A20230176730.law extRefs_A20230176730_0 = expectedExtFaults_A20230176730_0 := by decide +kernel

def extRefs_A20240019929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240019929", "4 d", 0⟩]
def expectedExtFaults_A20240019929_0 : List ParaFault := []
theorem ext_verified_A20240019929_0 : checkExtParaRefsTo DkLaw.D.A20240019929.law extRefs_A20240019929_0 = expectedExtFaults_A20240019929_0 := by decide +kernel

def extRefs_A20240020029_0 : List ExtParaRef := [⟨"§ 1, stk. 6", "A20240020029", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20240020029", "1", 4⟩]
def expectedExtFaults_A20240020029_0 : List ParaFault := []
theorem ext_verified_A20240020029_0 : checkExtParaRefsTo DkLaw.D.A20240020029.law extRefs_A20240020029_0 = expectedExtFaults_A20240020029_0 := by decide +kernel

def extRefs_A20240061230_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240061230", "15", 2⟩]
def expectedExtFaults_A20240061230_0 : List ParaFault := []
theorem ext_verified_A20240061230_0 : checkExtParaRefsTo DkLaw.D.A20240061230.law extRefs_A20240061230_0 = expectedExtFaults_A20240061230_0 := by decide +kernel

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240103129", "58", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "58", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "68", 0⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20240145230_0 : List ExtParaRef := [⟨"§ 17", "A20240145230", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20240145230", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20240145230", "5", 0⟩]
def expectedExtFaults_A20240145230_0 : List ParaFault := []
theorem ext_verified_A20240145230_0 : checkExtParaRefsTo DkLaw.D.A20240145230.law extRefs_A20240145230_0 = expectedExtFaults_A20240145230_0 := by decide +kernel

def extRefs_A20250025830_0 : List ExtParaRef := [⟨"§ 1, stk. 8", "A20250025830", "19", 2⟩, ⟨"Indledning (hjemmel)", "A20250025830", "17", 3⟩, ⟨"Indledning (hjemmel)", "A20250025830", "18", 2⟩]
def expectedExtFaults_A20250025830_0 : List ParaFault := []
theorem ext_verified_A20250025830_0 : checkExtParaRefsTo DkLaw.D.A20250025830.law extRefs_A20250025830_0 = expectedExtFaults_A20250025830_0 := by decide +kernel

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20250128629", "10", 1⟩, ⟨"§ 1, stk. 3", "A20250128629", "12", 1⟩, ⟨"§ 1, stk. 3", "A20250128629", "14 a", 1⟩, ⟨"§ 1, stk. 3", "A20250128629", "16", 1⟩, ⟨"§ 1, stk. 3", "A20250128629", "17", 1⟩, ⟨"§ 1, stk. 9", "A20250128629", "2", 2⟩, ⟨"§ 1, stk. 9", "A20250128629", "36", 3⟩, ⟨"§ 12", "A20250128629", "30 a", 1⟩, ⟨"§ 13", "A20250128629", "30 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250128629", "10", 4⟩, ⟨"Indledning (hjemmel)", "A20250128629", "13", 2⟩, ⟨"Indledning (hjemmel)", "A20250128629", "14 a", 4⟩, ⟨"Indledning (hjemmel)", "A20250128629", "16", 2⟩, ⟨"Indledning (hjemmel)", "A20250128629", "17", 4⟩, ⟨"Indledning (hjemmel)", "A20250128629", "30 a", 5⟩, ⟨"Indledning (hjemmel)", "A20250128629", "36", 3⟩, ⟨"Indledning (hjemmel)", "A20250128629", "52", 0⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

def extRefs_A20260039029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260039029", "10", 0⟩]
def expectedExtFaults_A20260039029_0 : List ParaFault := []
theorem ext_verified_A20260039029_0 : checkExtParaRefsTo DkLaw.D.A20260039029.law extRefs_A20260039029_0 = expectedExtFaults_A20260039029_0 := by decide +kernel

def extRefs_A20260042829_0 : List ExtParaRef := [⟨"§ 1, stk. 9", "A20260042829", "6 b", 5⟩, ⟨"Indledning (hjemmel)", "A20260042829", "6 b", 5⟩]
def expectedExtFaults_A20260042829_0 : List ParaFault := []
theorem ext_verified_A20260042829_0 : checkExtParaRefsTo DkLaw.D.A20260042829.law extRefs_A20260042829_0 = expectedExtFaults_A20260042829_0 := by decide +kernel

def extRefs_A20260043829_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20260043829", "6 a", 1⟩, ⟨"§ 9, stk. 2", "A20260043829", "6 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260043829", "6 a", 0⟩]
def expectedExtFaults_A20260043829_0 : List ParaFault := []
theorem ext_verified_A20260043829_0 : checkExtParaRefsTo DkLaw.D.A20260043829.law extRefs_A20260043829_0 = expectedExtFaults_A20260043829_0 := by decide +kernel

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 1, stk. 9", "A20260046529", "30", 5⟩, ⟨"Indledning (hjemmel)", "A20260046529", "30", 5⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260054429", "51 a", 1⟩, ⟨"§ 1, stk. 1", "A20260054429", "51 a", 2⟩, ⟨"§ 1, stk. 1", "A20260054429", "51 a", 3⟩, ⟨"§ 1, stk. 1", "A20260054429", "51 a", 5⟩, ⟨"§ 15", "A20260054429", "51 b", 1⟩, ⟨"§ 16", "A20260054429", "51 c", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "51 a", 6⟩, ⟨"Indledning (hjemmel)", "A20260054429", "51 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "51 b", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "51 c", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "51 c", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "90", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260084229", "88", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "88", 4⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 1⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_B20170152005_0 : List ExtParaRef := [⟨"§ 1, stk. 6", "B20170152005", "2", 0⟩]
def expectedExtFaults_B20170152005_0 : List ParaFault := []
theorem ext_verified_B20170152005_0 : checkExtParaRefsTo DkLaw.D.B20170152005.law extRefs_B20170152005_0 = expectedExtFaults_B20170152005_0 := by decide +kernel

end DkLaw.C.B20260077905
