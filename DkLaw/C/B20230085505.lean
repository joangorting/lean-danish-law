import DkLaw.Basic
import DkLaw.D.A20070024330
import DkLaw.D.A20100023230
import DkLaw.D.A20100052730
import DkLaw.D.A20130060930
import DkLaw.D.A20140071930
import DkLaw.D.A20150068630
import DkLaw.D.A20210193929
import DkLaw.D.A20220056530
import DkLaw.D.A20230109129
import DkLaw.D.A20250053629

namespace DkLaw.C.B20230085505
open DkLaw

def extRefs_A20070024330_0 : List ExtParaRef := [⟨"§ 9", "A20070024330", "1", 0⟩]
def expectedExtFaults_A20070024330_0 : List ParaFault := []
theorem ext_verified_A20070024330_0 : checkExtParaRefsTo DkLaw.D.A20070024330.law extRefs_A20070024330_0 = expectedExtFaults_A20070024330_0 := by decide +kernel

def extRefs_A20100023230_0 : List ExtParaRef := [⟨"§ 7", "A20100023230", "1", 0⟩, ⟨"§ 7", "A20100023230", "2", 0⟩, ⟨"§ 7", "A20100023230", "3", 3⟩]
def expectedExtFaults_A20100023230_0 : List ParaFault := []
theorem ext_verified_A20100023230_0 : checkExtParaRefsTo DkLaw.D.A20100023230.law extRefs_A20100023230_0 = expectedExtFaults_A20100023230_0 := by decide +kernel

def extRefs_A20100052730_0 : List ExtParaRef := [⟨"§ 6", "A20100052730", "1", 0⟩, ⟨"§ 6", "A20100052730", "3", 0⟩, ⟨"§ 6", "A20100052730", "4", 4⟩]
def expectedExtFaults_A20100052730_0 : List ParaFault := []
theorem ext_verified_A20100052730_0 : checkExtParaRefsTo DkLaw.D.A20100052730.law extRefs_A20100052730_0 = expectedExtFaults_A20100052730_0 := by decide +kernel

def extRefs_A20130060930_0 : List ExtParaRef := [⟨"§ 13", "A20130060930", "10", 1⟩, ⟨"§ 13", "A20130060930", "10", 6⟩, ⟨"§ 13", "A20130060930", "11", 0⟩, ⟨"§ 13", "A20130060930", "12", 0⟩, ⟨"§ 13", "A20130060930", "14 b", 1⟩, ⟨"§ 13", "A20130060930", "14 b", 3⟩, ⟨"§ 19, stk. 4", "A20130060930", "14 b", 1⟩]
def expectedExtFaults_A20130060930_0 : List ParaFault := [⟨"§ 13", "A20130060930 § 14 b", "missing_para"⟩, ⟨"§ 13", "A20130060930 § 14 b", "missing_para"⟩, ⟨"§ 19, stk. 4", "A20130060930 § 14 b", "missing_para"⟩]
theorem ext_verified_A20130060930_0 : checkExtParaRefsTo DkLaw.D.A20130060930.law extRefs_A20130060930_0 = expectedExtFaults_A20130060930_0 := by decide +kernel

def extRefs_A20140071930_0 : List ExtParaRef := [⟨"§ 15, stk. 1", "A20140071930", "1", 0⟩]
def expectedExtFaults_A20140071930_0 : List ParaFault := []
theorem ext_verified_A20140071930_0 : checkExtParaRefsTo DkLaw.D.A20140071930.law extRefs_A20140071930_0 = expectedExtFaults_A20140071930_0 := by decide +kernel

def extRefs_A20150068630_0 : List ExtParaRef := [⟨"§ 8", "A20150068630", "129", 0⟩]
def expectedExtFaults_A20150068630_0 : List ParaFault := []
theorem ext_verified_A20150068630_0 : checkExtParaRefsTo DkLaw.D.A20150068630.law extRefs_A20150068630_0 = expectedExtFaults_A20150068630_0 := by decide +kernel

def extRefs_A20210193929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210193929", "17", 1⟩, ⟨"Indledning (hjemmel)", "A20210193929", "17", 5⟩]
def expectedExtFaults_A20210193929_0 : List ParaFault := []
theorem ext_verified_A20210193929_0 : checkExtParaRefsTo DkLaw.D.A20210193929.law extRefs_A20210193929_0 = expectedExtFaults_A20210193929_0 := by decide +kernel

def extRefs_A20220056530_0 : List ExtParaRef := [⟨"§ 16", "A20220056530", "1", 1⟩]
def expectedExtFaults_A20220056530_0 : List ParaFault := []
theorem ext_verified_A20220056530_0 : checkExtParaRefsTo DkLaw.D.A20220056530.law extRefs_A20220056530_0 = expectedExtFaults_A20220056530_0 := by decide +kernel

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 15, stk. 2", "A20230109129", "33", 0⟩, ⟨"§ 15, stk. 2", "A20230109129", "38", 0⟩, ⟨"§ 17, stk. 1", "A20230109129", "20", 2⟩, ⟨"§ 17, stk. 1", "A20230109129", "21", 0⟩, ⟨"§ 17, stk. 1", "A20230109129", "22", 2⟩, ⟨"§ 17, stk. 1", "A20230109129", "37 b", 1⟩, ⟨"§ 17, stk. 1", "A20230109129", "37 b", 3⟩, ⟨"§ 17, stk. 1", "A20230109129", "110 a", 0⟩, ⟨"§ 17, stk. 2", "A20230109129", "18", 1⟩, ⟨"§ 17, stk. 3", "A20230109129", "29 a", 0⟩, ⟨"§ 17, stk. 3", "A20230109129", "38", 0⟩, ⟨"§ 19, stk. 4", "A20230109129", "37 b", 1⟩, ⟨"Indledning (hjemmel)", "A20230109129", "102", 1⟩, ⟨"Indledning (hjemmel)", "A20230109129", "112", 1⟩, ⟨"Indledning (hjemmel)", "A20230109129", "113", 1⟩, ⟨"Indledning (hjemmel)", "A20230109129", "113", 4⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := []
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

def extRefs_A20250053629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250053629", "20", 5⟩, ⟨"Indledning (hjemmel)", "A20250053629", "21", 7⟩]
def expectedExtFaults_A20250053629_0 : List ParaFault := []
theorem ext_verified_A20250053629_0 : checkExtParaRefsTo DkLaw.D.A20250053629.law extRefs_A20250053629_0 = expectedExtFaults_A20250053629_0 := by decide +kernel

end DkLaw.C.B20230085505
