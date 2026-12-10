import DkLaw.Basic
import DkLaw.D.A20180170530
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229
import DkLaw.D.A20260095329

namespace DkLaw.C.B20260050905
open DkLaw

def extRefs_A20180170530_0 : List ExtParaRef := [⟨"§ 1", "A20180170530", "54 a", 2⟩, ⟨"§ 1", "A20180170530", "15", 0⟩, ⟨"§ 1", "A20180170530", "17", 0⟩]
def expectedExtFaults_A20180170530_0 : List ParaFault := [⟨"§ 1", "A20180170530 § 54 a", "missing_para"⟩]
theorem ext_verified_A20180170530_0 : checkExtParaRefsTo DkLaw.D.A20180170530.law extRefs_A20180170530_0 = expectedExtFaults_A20180170530_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1", "A20260064129", "174", 3⟩, ⟨"§ 1", "A20260064129", "174", 1⟩, ⟨"§ 1", "A20260064129", "174", 4⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 1", "A20260064229", "195", 4⟩, ⟨"§ 1", "A20260064229", "195", 1⟩, ⟨"§ 1", "A20260064229", "62", 2⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1", "A20260095329", "62 l", 11⟩, ⟨"§ 1", "A20260095329", "62 l", 1⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20260050905
